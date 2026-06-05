abstract class GraphStates {}

final class GraphInitState extends GraphStates{}

final class GraphCommitToNodeLoadingState extends GraphStates{}
final class GraphCommitToNodeSucccessState extends GraphStates{}
final class GraphCommitToNodeErrorState extends GraphStates{}